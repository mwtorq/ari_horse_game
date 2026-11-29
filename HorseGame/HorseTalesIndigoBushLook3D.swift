import SceneKit
import UIKit

/// Soft HT IndigoBush accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesIndigoBushLook3D {

    static func applyAll(on root: SCNNode) {
        addIdbBlooms(on: root)
        addIdbStems(on: root)
        addIdbLeaves(on: root)
        addIdbBees(on: root)
        addIdbDew(on: root)
        addIdbGrass(on: root)
        addIdbButterfly(on: root)
        addIdbStone(on: root)
        addIdbSoil(on: root)
        addIdbCloth(on: root)
        addIdbBase(on: root)
        addIdbShadow(on: root)
        polishIndigoBushMaterials(on: root)
    }

    private static func addIdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.indigoBushBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.22, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdbStems(on root: SCNNode) {
        if root.childNode(withName: "htIdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.indigoBushStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.11, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.indigoBushLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.25, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIdbBees(on root: SCNNode) {
        if root.childNode(withName: "htIdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.indigoBushBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.32, p.z + 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdbDew(on root: SCNNode) {
        if root.childNode(withName: "htIdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.indigoBushDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.12, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htIdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.indigoBushGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.24, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.indigoBushButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.38, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdbStone(on root: SCNNode) {
        if root.childNode(withName: "htIdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.indigoBushStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htIdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.indigoBushSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addIdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htIdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.indigoBushCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addIdbBase(on root: SCNNode) {
        if root.childNode(withName: "htIdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.indigoBushBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addIdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htIdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.indigoBushShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishIndigoBushMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
