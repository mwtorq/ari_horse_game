import SceneKit
import UIKit

/// Soft HT SoftCarpetbagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCarpetbagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXfqBlooms(on: root)
        addXfqStems(on: root)
        addXfqLeaves(on: root)
        addXfqBees(on: root)
        addXfqDew(on: root)
        addXfqGrass(on: root)
        addXfqButterfly(on: root)
        addXfqStone(on: root)
        addXfqSoil(on: root)
        addXfqCloth(on: root)
        addXfqBase(on: root)
        addXfqShadow(on: root)
        polishSoftCarpetbagMossCrestMaterials(on: root)
    }

    private static func addXfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCarpetbagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfqStems(on root: SCNNode) {
        if root.childNode(withName: "htXfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCarpetbagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCarpetbagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXfqBees(on root: SCNNode) {
        if root.childNode(withName: "htXfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCarpetbagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfqDew(on root: SCNNode) {
        if root.childNode(withName: "htXfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCarpetbagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htXfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCarpetbagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCarpetbagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXfqStone(on root: SCNNode) {
        if root.childNode(withName: "htXfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCarpetbagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htXfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarpetbagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htXfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarpetbagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfqBase(on root: SCNNode) {
        if root.childNode(withName: "htXfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarpetbagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htXfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXfqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCarpetbagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCarpetbagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
