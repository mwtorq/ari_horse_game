import SceneKit
import UIKit

/// Soft HT SoftStemonitisCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStemonitisCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGiwBlooms(on: root)
        addGiwStems(on: root)
        addGiwLeaves(on: root)
        addGiwBees(on: root)
        addGiwDew(on: root)
        addGiwGrass(on: root)
        addGiwButterfly(on: root)
        addGiwStone(on: root)
        addGiwSoil(on: root)
        addGiwCloth(on: root)
        addGiwBase(on: root)
        addGiwShadow(on: root)
        polishSoftStemonitisCrestMaterials(on: root)
    }

    private static func addGiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStemonitisCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiwStems(on root: SCNNode) {
        if root.childNode(withName: "htGiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStemonitisCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStemonitisCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGiwBees(on root: SCNNode) {
        if root.childNode(withName: "htGiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStemonitisCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiwDew(on root: SCNNode) {
        if root.childNode(withName: "htGiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStemonitisCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htGiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStemonitisCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStemonitisCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiwStone(on root: SCNNode) {
        if root.childNode(withName: "htGiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStemonitisCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htGiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStemonitisCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htGiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStemonitisCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiwBase(on root: SCNNode) {
        if root.childNode(withName: "htGiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStemonitisCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htGiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStemonitisCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStemonitisCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
