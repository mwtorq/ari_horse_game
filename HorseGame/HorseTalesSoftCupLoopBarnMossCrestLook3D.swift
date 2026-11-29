import SceneKit
import UIKit

/// Soft HT SoftCupLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDLBlooms(on: root)
        addJDLStems(on: root)
        addJDLLeaves(on: root)
        addJDLBees(on: root)
        addJDLDew(on: root)
        addJDLGrass(on: root)
        addJDLButterfly(on: root)
        addJDLStone(on: root)
        addJDLSoil(on: root)
        addJDLCloth(on: root)
        addJDLBase(on: root)
        addJDLShadow(on: root)
        polishSoftCupLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJDLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDLStems(on root: SCNNode) {
        if root.childNode(withName: "htJDLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDLBees(on root: SCNNode) {
        if root.childNode(withName: "htJDLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDLDew(on root: SCNNode) {
        if root.childNode(withName: "htJDLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDLStone(on root: SCNNode) {
        if root.childNode(withName: "htJDLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDLBase(on root: SCNNode) {
        if root.childNode(withName: "htJDLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softCupLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
