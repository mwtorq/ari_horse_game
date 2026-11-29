import SceneKit
import UIKit

/// Soft HT SoftDutchDoorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchDoorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQRBlooms(on: root)
        addFQRStems(on: root)
        addFQRLeaves(on: root)
        addFQRBees(on: root)
        addFQRDew(on: root)
        addFQRGrass(on: root)
        addFQRButterfly(on: root)
        addFQRStone(on: root)
        addFQRSoil(on: root)
        addFQRCloth(on: root)
        addFQRBase(on: root)
        addFQRShadow(on: root)
        polishSoftDutchDoorBarnMossCrestMaterials(on: root)
    }

    private static func addFQRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchDoorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQRStems(on root: SCNNode) {
        if root.childNode(withName: "htFQRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchDoorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchDoorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQRBees(on root: SCNNode) {
        if root.childNode(withName: "htFQRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchDoorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQRDew(on root: SCNNode) {
        if root.childNode(withName: "htFQRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchDoorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchDoorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchDoorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQRStone(on root: SCNNode) {
        if root.childNode(withName: "htFQRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchDoorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQRBase(on root: SCNNode) {
        if root.childNode(withName: "htFQRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchDoorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
