import SceneKit
import UIKit

/// Soft HT SoftOrchardBaleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOrchardBaleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPNBlooms(on: root)
        addFPNStems(on: root)
        addFPNLeaves(on: root)
        addFPNBees(on: root)
        addFPNDew(on: root)
        addFPNGrass(on: root)
        addFPNButterfly(on: root)
        addFPNStone(on: root)
        addFPNSoil(on: root)
        addFPNCloth(on: root)
        addFPNBase(on: root)
        addFPNShadow(on: root)
        polishSoftOrchardBaleBarnMossCrestMaterials(on: root)
    }

    private static func addFPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softOrchardBaleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPNStems(on root: SCNNode) {
        if root.childNode(withName: "htFPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softOrchardBaleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softOrchardBaleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPNBees(on root: SCNNode) {
        if root.childNode(withName: "htFPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softOrchardBaleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPNDew(on root: SCNNode) {
        if root.childNode(withName: "htFPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softOrchardBaleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softOrchardBaleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softOrchardBaleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPNStone(on root: SCNNode) {
        if root.childNode(withName: "htFPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softOrchardBaleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOrchardBaleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOrchardBaleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPNBase(on root: SCNNode) {
        if root.childNode(withName: "htFPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOrchardBaleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softOrchardBaleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOrchardBaleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
