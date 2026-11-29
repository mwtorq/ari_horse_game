import SceneKit
import UIKit

/// Soft HT SoftRosetteClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRRBlooms(on: root)
        addIRRStems(on: root)
        addIRRLeaves(on: root)
        addIRRBees(on: root)
        addIRRDew(on: root)
        addIRRGrass(on: root)
        addIRRButterfly(on: root)
        addIRRStone(on: root)
        addIRRSoil(on: root)
        addIRRCloth(on: root)
        addIRRBase(on: root)
        addIRRShadow(on: root)
        polishSoftRosetteClothMossCrestMaterials(on: root)
    }

    private static func addIRRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRRStems(on root: SCNNode) {
        if root.childNode(withName: "htIRRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRRBees(on root: SCNNode) {
        if root.childNode(withName: "htIRRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRRDew(on root: SCNNode) {
        if root.childNode(withName: "htIRRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRRStone(on root: SCNNode) {
        if root.childNode(withName: "htIRRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRRBase(on root: SCNNode) {
        if root.childNode(withName: "htIRRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRosetteClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
