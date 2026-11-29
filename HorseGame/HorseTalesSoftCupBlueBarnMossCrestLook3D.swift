import SceneKit
import UIKit

/// Soft HT SoftCupBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCupBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJCLBlooms(on: root)
        addJCLStems(on: root)
        addJCLLeaves(on: root)
        addJCLBees(on: root)
        addJCLDew(on: root)
        addJCLGrass(on: root)
        addJCLButterfly(on: root)
        addJCLStone(on: root)
        addJCLSoil(on: root)
        addJCLCloth(on: root)
        addJCLBase(on: root)
        addJCLShadow(on: root)
        polishSoftCupBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJCLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJCLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCupBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCLStems(on root: SCNNode) {
        if root.childNode(withName: "htJCLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCupBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJCLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCupBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJCLBees(on root: SCNNode) {
        if root.childNode(withName: "htJCLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCupBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCLDew(on root: SCNNode) {
        if root.childNode(withName: "htJCLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCupBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJCLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJCLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCupBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJCLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJCLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCupBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJCLStone(on root: SCNNode) {
        if root.childNode(withName: "htJCLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCupBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJCLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJCLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJCLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCLBase(on root: SCNNode) {
        if root.childNode(withName: "htJCLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJCLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJCLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJCLShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCupBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCupBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
