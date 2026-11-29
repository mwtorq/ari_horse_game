import SceneKit
import UIKit

/// Soft HT SoftBarnPhoneBoothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnPhoneBoothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPRBlooms(on: root)
        addGPRStems(on: root)
        addGPRLeaves(on: root)
        addGPRBees(on: root)
        addGPRDew(on: root)
        addGPRGrass(on: root)
        addGPRButterfly(on: root)
        addGPRStone(on: root)
        addGPRSoil(on: root)
        addGPRCloth(on: root)
        addGPRBase(on: root)
        addGPRShadow(on: root)
        polishSoftBarnPhoneBoothMossCrestMaterials(on: root)
    }

    private static func addGPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnPhoneBoothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPRStems(on root: SCNNode) {
        if root.childNode(withName: "htGPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnPhoneBoothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnPhoneBoothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPRBees(on root: SCNNode) {
        if root.childNode(withName: "htGPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnPhoneBoothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPRDew(on root: SCNNode) {
        if root.childNode(withName: "htGPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnPhoneBoothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnPhoneBoothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnPhoneBoothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPRStone(on root: SCNNode) {
        if root.childNode(withName: "htGPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnPhoneBoothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnPhoneBoothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnPhoneBoothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPRBase(on root: SCNNode) {
        if root.childNode(withName: "htGPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnPhoneBoothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarnPhoneBoothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnPhoneBoothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
