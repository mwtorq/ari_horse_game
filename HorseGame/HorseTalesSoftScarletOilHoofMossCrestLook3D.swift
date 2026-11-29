import SceneKit
import UIKit

/// Soft HT SoftScarletOilHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarletOilHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDJBlooms(on: root)
        addFDJStems(on: root)
        addFDJLeaves(on: root)
        addFDJBees(on: root)
        addFDJDew(on: root)
        addFDJGrass(on: root)
        addFDJButterfly(on: root)
        addFDJStone(on: root)
        addFDJSoil(on: root)
        addFDJCloth(on: root)
        addFDJBase(on: root)
        addFDJShadow(on: root)
        polishSoftScarletOilHoofMossCrestMaterials(on: root)
    }

    private static func addFDJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarletOilHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDJStems(on root: SCNNode) {
        if root.childNode(withName: "htFDJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarletOilHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarletOilHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDJBees(on root: SCNNode) {
        if root.childNode(withName: "htFDJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarletOilHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDJDew(on root: SCNNode) {
        if root.childNode(withName: "htFDJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarletOilHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarletOilHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarletOilHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDJStone(on root: SCNNode) {
        if root.childNode(withName: "htFDJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarletOilHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarletOilHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarletOilHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDJBase(on root: SCNNode) {
        if root.childNode(withName: "htFDJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarletOilHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softScarletOilHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarletOilHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
