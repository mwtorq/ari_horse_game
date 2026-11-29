import SceneKit
import UIKit

/// Soft HT SoftPennantGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPennantGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIVDBlooms(on: root)
        addIVDStems(on: root)
        addIVDLeaves(on: root)
        addIVDBees(on: root)
        addIVDDew(on: root)
        addIVDGrass(on: root)
        addIVDButterfly(on: root)
        addIVDStone(on: root)
        addIVDSoil(on: root)
        addIVDCloth(on: root)
        addIVDBase(on: root)
        addIVDShadow(on: root)
        polishSoftPennantGreenBarnMossCrestMaterials(on: root)
    }

    private static func addIVDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIVDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPennantGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVDStems(on root: SCNNode) {
        if root.childNode(withName: "htIVDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPennantGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIVDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPennantGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIVDBees(on root: SCNNode) {
        if root.childNode(withName: "htIVDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPennantGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVDDew(on root: SCNNode) {
        if root.childNode(withName: "htIVDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPennantGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIVDGrass(on root: SCNNode) {
        if root.childNode(withName: "htIVDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPennantGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIVDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIVDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPennantGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIVDStone(on root: SCNNode) {
        if root.childNode(withName: "htIVDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPennantGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIVDSoil(on root: SCNNode) {
        if root.childNode(withName: "htIVDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVDCloth(on root: SCNNode) {
        if root.childNode(withName: "htIVDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVDBase(on root: SCNNode) {
        if root.childNode(withName: "htIVDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIVDShadow(on root: SCNNode) {
        if root.childNode(withName: "htIVDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIVDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPennantGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPennantGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
