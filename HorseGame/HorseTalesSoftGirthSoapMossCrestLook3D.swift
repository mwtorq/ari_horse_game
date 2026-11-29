import SceneKit
import UIKit

/// Soft HT SoftGirthSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVRBlooms(on: root)
        addHVRStems(on: root)
        addHVRLeaves(on: root)
        addHVRBees(on: root)
        addHVRDew(on: root)
        addHVRGrass(on: root)
        addHVRButterfly(on: root)
        addHVRStone(on: root)
        addHVRSoil(on: root)
        addHVRCloth(on: root)
        addHVRBase(on: root)
        addHVRShadow(on: root)
        polishSoftGirthSoapMossCrestMaterials(on: root)
    }

    private static func addHVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVRStems(on root: SCNNode) {
        if root.childNode(withName: "htHVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVRBees(on root: SCNNode) {
        if root.childNode(withName: "htHVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVRDew(on root: SCNNode) {
        if root.childNode(withName: "htHVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVRStone(on root: SCNNode) {
        if root.childNode(withName: "htHVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVRBase(on root: SCNNode) {
        if root.childNode(withName: "htHVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGirthSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
