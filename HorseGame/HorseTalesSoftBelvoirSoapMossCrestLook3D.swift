import SceneKit
import UIKit

/// Soft HT SoftBelvoirSoapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBelvoirSoapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFFDBlooms(on: root)
        addFFDStems(on: root)
        addFFDLeaves(on: root)
        addFFDBees(on: root)
        addFFDDew(on: root)
        addFFDGrass(on: root)
        addFFDButterfly(on: root)
        addFFDStone(on: root)
        addFFDSoil(on: root)
        addFFDCloth(on: root)
        addFFDBase(on: root)
        addFFDShadow(on: root)
        polishSoftBelvoirSoapMossCrestMaterials(on: root)
    }

    private static func addFFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBelvoirSoapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFDStems(on root: SCNNode) {
        if root.childNode(withName: "htFFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBelvoirSoapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBelvoirSoapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFFDBees(on root: SCNNode) {
        if root.childNode(withName: "htFFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBelvoirSoapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFDDew(on root: SCNNode) {
        if root.childNode(withName: "htFFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBelvoirSoapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htFFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBelvoirSoapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBelvoirSoapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFFDStone(on root: SCNNode) {
        if root.childNode(withName: "htFFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBelvoirSoapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htFFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelvoirSoapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htFFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelvoirSoapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFDBase(on root: SCNNode) {
        if root.childNode(withName: "htFFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelvoirSoapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htFFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFFDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBelvoirSoapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBelvoirSoapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
