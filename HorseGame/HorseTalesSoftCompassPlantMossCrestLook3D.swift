import SceneKit
import UIKit

/// Soft HT SoftCompassPlantMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassPlantMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYhxBlooms(on: root)
        addYhxStems(on: root)
        addYhxLeaves(on: root)
        addYhxBees(on: root)
        addYhxDew(on: root)
        addYhxGrass(on: root)
        addYhxButterfly(on: root)
        addYhxStone(on: root)
        addYhxSoil(on: root)
        addYhxCloth(on: root)
        addYhxBase(on: root)
        addYhxShadow(on: root)
        polishSoftCompassPlantMossCrestMaterials(on: root)
    }

    private static func addYhxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYhxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassPlantMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhxStems(on root: SCNNode) {
        if root.childNode(withName: "htYhxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassPlantMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYhxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassPlantMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYhxBees(on root: SCNNode) {
        if root.childNode(withName: "htYhxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassPlantMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhxDew(on root: SCNNode) {
        if root.childNode(withName: "htYhxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassPlantMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYhxGrass(on root: SCNNode) {
        if root.childNode(withName: "htYhxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassPlantMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYhxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYhxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassPlantMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYhxStone(on root: SCNNode) {
        if root.childNode(withName: "htYhxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassPlantMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYhxSoil(on root: SCNNode) {
        if root.childNode(withName: "htYhxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassPlantMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhxCloth(on root: SCNNode) {
        if root.childNode(withName: "htYhxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassPlantMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhxBase(on root: SCNNode) {
        if root.childNode(withName: "htYhxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassPlantMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYhxShadow(on root: SCNNode) {
        if root.childNode(withName: "htYhxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYhxShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCompassPlantMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassPlantMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
