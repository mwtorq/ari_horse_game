import SceneKit
import UIKit

/// Soft HT SoftLimbMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimbMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLipBlooms(on: root)
        addLipStems(on: root)
        addLipLeaves(on: root)
        addLipBees(on: root)
        addLipDew(on: root)
        addLipGrass(on: root)
        addLipButterfly(on: root)
        addLipStone(on: root)
        addLipSoil(on: root)
        addLipCloth(on: root)
        addLipBase(on: root)
        addLipShadow(on: root)
        polishSoftLimbMossCrestMaterials(on: root)
    }

    private static func addLipBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLipBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimbMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLipStems(on root: SCNNode) {
        if root.childNode(withName: "htLipStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimbMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLipLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLipLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimbMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLipBees(on root: SCNNode) {
        if root.childNode(withName: "htLipBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimbMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLipDew(on root: SCNNode) {
        if root.childNode(withName: "htLipDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimbMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLipGrass(on root: SCNNode) {
        if root.childNode(withName: "htLipGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimbMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLipButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLipButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimbMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLipStone(on root: SCNNode) {
        if root.childNode(withName: "htLipStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimbMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLipSoil(on root: SCNNode) {
        if root.childNode(withName: "htLipSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimbMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLipCloth(on root: SCNNode) {
        if root.childNode(withName: "htLipCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimbMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLipBase(on root: SCNNode) {
        if root.childNode(withName: "htLipBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimbMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLipShadow(on root: SCNNode) {
        if root.childNode(withName: "htLipShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLipShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimbMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimbMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
