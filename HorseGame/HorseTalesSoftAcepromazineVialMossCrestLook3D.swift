import SceneKit
import UIKit

/// Soft HT SoftAcepromazineVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcepromazineVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGHMBlooms(on: root)
        addGHMStems(on: root)
        addGHMLeaves(on: root)
        addGHMBees(on: root)
        addGHMDew(on: root)
        addGHMGrass(on: root)
        addGHMButterfly(on: root)
        addGHMStone(on: root)
        addGHMSoil(on: root)
        addGHMCloth(on: root)
        addGHMBase(on: root)
        addGHMShadow(on: root)
        polishSoftAcepromazineVialMossCrestMaterials(on: root)
    }

    private static func addGHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcepromazineVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHMStems(on root: SCNNode) {
        if root.childNode(withName: "htGHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcepromazineVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcepromazineVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGHMBees(on root: SCNNode) {
        if root.childNode(withName: "htGHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcepromazineVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHMDew(on root: SCNNode) {
        if root.childNode(withName: "htGHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcepromazineVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcepromazineVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcepromazineVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGHMStone(on root: SCNNode) {
        if root.childNode(withName: "htGHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcepromazineVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAcepromazineVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAcepromazineVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHMBase(on root: SCNNode) {
        if root.childNode(withName: "htGHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAcepromazineVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGHMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softAcepromazineVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcepromazineVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
