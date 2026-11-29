import SceneKit
import UIKit

/// Soft HT SoftHBraceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHBraceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXRBlooms(on: root)
        addFXRStems(on: root)
        addFXRLeaves(on: root)
        addFXRBees(on: root)
        addFXRDew(on: root)
        addFXRGrass(on: root)
        addFXRButterfly(on: root)
        addFXRStone(on: root)
        addFXRSoil(on: root)
        addFXRCloth(on: root)
        addFXRBase(on: root)
        addFXRShadow(on: root)
        polishSoftHBraceBarnMossCrestMaterials(on: root)
    }

    private static func addFXRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHBraceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXRStems(on root: SCNNode) {
        if root.childNode(withName: "htFXRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHBraceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHBraceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXRBees(on root: SCNNode) {
        if root.childNode(withName: "htFXRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHBraceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXRDew(on root: SCNNode) {
        if root.childNode(withName: "htFXRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHBraceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHBraceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHBraceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXRStone(on root: SCNNode) {
        if root.childNode(withName: "htFXRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHBraceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHBraceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHBraceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXRBase(on root: SCNNode) {
        if root.childNode(withName: "htFXRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHBraceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHBraceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHBraceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
