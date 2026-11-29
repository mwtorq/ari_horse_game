import SceneKit
import UIKit

/// Soft HT SoftDutchDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDutchDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUPBlooms(on: root)
        addAUPStems(on: root)
        addAUPLeaves(on: root)
        addAUPBees(on: root)
        addAUPDew(on: root)
        addAUPGrass(on: root)
        addAUPButterfly(on: root)
        addAUPStone(on: root)
        addAUPSoil(on: root)
        addAUPCloth(on: root)
        addAUPBase(on: root)
        addAUPShadow(on: root)
        polishSoftDutchDoorMossCrestMaterials(on: root)
    }

    private static func addAUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDutchDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUPStems(on root: SCNNode) {
        if root.childNode(withName: "htAUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDutchDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDutchDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUPBees(on root: SCNNode) {
        if root.childNode(withName: "htAUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDutchDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUPDew(on root: SCNNode) {
        if root.childNode(withName: "htAUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDutchDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDutchDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDutchDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUPStone(on root: SCNNode) {
        if root.childNode(withName: "htAUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDutchDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUPBase(on root: SCNNode) {
        if root.childNode(withName: "htAUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDutchDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDutchDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
