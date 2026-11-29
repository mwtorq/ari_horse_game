import SceneKit
import UIKit

/// Soft HT SoftEpsomHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEpsomHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBDBlooms(on: root)
        addFBDStems(on: root)
        addFBDLeaves(on: root)
        addFBDBees(on: root)
        addFBDDew(on: root)
        addFBDGrass(on: root)
        addFBDButterfly(on: root)
        addFBDStone(on: root)
        addFBDSoil(on: root)
        addFBDCloth(on: root)
        addFBDBase(on: root)
        addFBDShadow(on: root)
        polishSoftEpsomHoofMossCrestMaterials(on: root)
    }

    private static func addFBDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEpsomHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBDStems(on root: SCNNode) {
        if root.childNode(withName: "htFBDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEpsomHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEpsomHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBDBees(on root: SCNNode) {
        if root.childNode(withName: "htFBDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEpsomHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBDDew(on root: SCNNode) {
        if root.childNode(withName: "htFBDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEpsomHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEpsomHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEpsomHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBDStone(on root: SCNNode) {
        if root.childNode(withName: "htFBDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEpsomHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEpsomHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEpsomHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBDBase(on root: SCNNode) {
        if root.childNode(withName: "htFBDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEpsomHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEpsomHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEpsomHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
