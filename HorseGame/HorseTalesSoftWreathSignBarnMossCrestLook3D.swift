import SceneKit
import UIKit

/// Soft HT SoftWreathSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFLBlooms(on: root)
        addJFLStems(on: root)
        addJFLLeaves(on: root)
        addJFLBees(on: root)
        addJFLDew(on: root)
        addJFLGrass(on: root)
        addJFLButterfly(on: root)
        addJFLStone(on: root)
        addJFLSoil(on: root)
        addJFLCloth(on: root)
        addJFLBase(on: root)
        addJFLShadow(on: root)
        polishSoftWreathSignBarnMossCrestMaterials(on: root)
    }

    private static func addJFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFLStems(on root: SCNNode) {
        if root.childNode(withName: "htJFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFLBees(on root: SCNNode) {
        if root.childNode(withName: "htJFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFLDew(on root: SCNNode) {
        if root.childNode(withName: "htJFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFLStone(on root: SCNNode) {
        if root.childNode(withName: "htJFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFLBase(on root: SCNNode) {
        if root.childNode(withName: "htJFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFLShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWreathSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
