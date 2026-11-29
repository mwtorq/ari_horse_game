import SceneKit
import UIKit

/// Soft HT SoftHoneySalveHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneySalveHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDRBlooms(on: root)
        addFDRStems(on: root)
        addFDRLeaves(on: root)
        addFDRBees(on: root)
        addFDRDew(on: root)
        addFDRGrass(on: root)
        addFDRButterfly(on: root)
        addFDRStone(on: root)
        addFDRSoil(on: root)
        addFDRCloth(on: root)
        addFDRBase(on: root)
        addFDRShadow(on: root)
        polishSoftHoneySalveHoofMossCrestMaterials(on: root)
    }

    private static func addFDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneySalveHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDRStems(on root: SCNNode) {
        if root.childNode(withName: "htFDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneySalveHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneySalveHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDRBees(on root: SCNNode) {
        if root.childNode(withName: "htFDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneySalveHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDRDew(on root: SCNNode) {
        if root.childNode(withName: "htFDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneySalveHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneySalveHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneySalveHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDRStone(on root: SCNNode) {
        if root.childNode(withName: "htFDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneySalveHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoneySalveHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoneySalveHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDRBase(on root: SCNNode) {
        if root.childNode(withName: "htFDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoneySalveHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHoneySalveHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneySalveHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
