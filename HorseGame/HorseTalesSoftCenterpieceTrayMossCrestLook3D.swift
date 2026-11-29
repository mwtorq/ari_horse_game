import SceneKit
import UIKit

/// Soft HT SoftCenterpieceTrayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCenterpieceTrayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWRBlooms(on: root)
        addDWRStems(on: root)
        addDWRLeaves(on: root)
        addDWRBees(on: root)
        addDWRDew(on: root)
        addDWRGrass(on: root)
        addDWRButterfly(on: root)
        addDWRStone(on: root)
        addDWRSoil(on: root)
        addDWRCloth(on: root)
        addDWRBase(on: root)
        addDWRShadow(on: root)
        polishSoftCenterpieceTrayMossCrestMaterials(on: root)
    }

    private static func addDWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCenterpieceTrayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWRStems(on root: SCNNode) {
        if root.childNode(withName: "htDWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCenterpieceTrayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCenterpieceTrayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWRBees(on root: SCNNode) {
        if root.childNode(withName: "htDWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCenterpieceTrayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWRDew(on root: SCNNode) {
        if root.childNode(withName: "htDWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCenterpieceTrayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCenterpieceTrayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCenterpieceTrayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWRStone(on root: SCNNode) {
        if root.childNode(withName: "htDWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCenterpieceTrayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCenterpieceTrayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCenterpieceTrayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWRBase(on root: SCNNode) {
        if root.childNode(withName: "htDWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCenterpieceTrayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCenterpieceTrayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCenterpieceTrayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
