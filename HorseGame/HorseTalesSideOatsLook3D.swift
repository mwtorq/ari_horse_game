import SceneKit
import UIKit

/// Soft HT SideOats accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSideOatsLook3D {

    static func applyAll(on root: SCNNode) {
        addSdoBlooms(on: root)
        addSdoStems(on: root)
        addSdoLeaves(on: root)
        addSdoBees(on: root)
        addSdoDew(on: root)
        addSdoGrass(on: root)
        addSdoButterfly(on: root)
        addSdoStone(on: root)
        addSdoSoil(on: root)
        addSdoCloth(on: root)
        addSdoBase(on: root)
        addSdoShadow(on: root)
        polishSideOatsMaterials(on: root)
    }

    private static func addSdoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.sideOatsBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.24, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdoStems(on root: SCNNode) {
        if root.childNode(withName: "htSdoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.sideOatsStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.12, p.z + -0.4 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.sideOatsLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.27, p.z + -0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdoBees(on root: SCNNode) {
        if root.childNode(withName: "htSdoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.sideOatsBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.34, p.z + -0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdoDew(on root: SCNNode) {
        if root.childNode(withName: "htSdoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.sideOatsDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.13, p.z + -0.35)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdoGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.sideOatsGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.26, p.z + -0.5)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.sideOatsButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.4, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdoStone(on root: SCNNode) {
        if root.childNode(withName: "htSdoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.sideOatsStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.25)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdoSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.sideOatsSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.35)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addSdoCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.sideOatsCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.35)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSdoBase(on root: SCNNode) {
        if root.childNode(withName: "htSdoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.sideOatsBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.35)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSdoShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdoShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.sideOatsShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.35)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSideOatsMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
