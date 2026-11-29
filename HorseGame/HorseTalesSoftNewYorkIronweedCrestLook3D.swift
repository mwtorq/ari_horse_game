import SceneKit
import UIKit

/// Soft HT SoftNewYorkIronweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNewYorkIronweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNycBlooms(on: root)
        addNycStems(on: root)
        addNycLeaves(on: root)
        addNycBees(on: root)
        addNycDew(on: root)
        addNycGrass(on: root)
        addNycButterfly(on: root)
        addNycStone(on: root)
        addNycSoil(on: root)
        addNycCloth(on: root)
        addNycBase(on: root)
        addNycShadow(on: root)
        polishSoftNewYorkIronweedCrestMaterials(on: root)
    }

    private static func addNycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNewYorkIronweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNycStems(on root: SCNNode) {
        if root.childNode(withName: "htNycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNewYorkIronweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNewYorkIronweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNycBees(on root: SCNNode) {
        if root.childNode(withName: "htNycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNewYorkIronweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNycDew(on root: SCNNode) {
        if root.childNode(withName: "htNycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNewYorkIronweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNycGrass(on root: SCNNode) {
        if root.childNode(withName: "htNycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNewYorkIronweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNewYorkIronweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNycStone(on root: SCNNode) {
        if root.childNode(withName: "htNycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNewYorkIronweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNycSoil(on root: SCNNode) {
        if root.childNode(withName: "htNycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewYorkIronweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNycCloth(on root: SCNNode) {
        if root.childNode(withName: "htNycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewYorkIronweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNycBase(on root: SCNNode) {
        if root.childNode(withName: "htNycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewYorkIronweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNycShadow(on root: SCNNode) {
        if root.childNode(withName: "htNycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNycShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNewYorkIronweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNewYorkIronweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
