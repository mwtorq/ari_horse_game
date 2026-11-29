import SceneKit
import UIKit

/// Soft HT SoftSnakeRiverWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnakeRiverWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSrwBlooms(on: root)
        addSrwStems(on: root)
        addSrwLeaves(on: root)
        addSrwBees(on: root)
        addSrwDew(on: root)
        addSrwGrass(on: root)
        addSrwButterfly(on: root)
        addSrwStone(on: root)
        addSrwSoil(on: root)
        addSrwCloth(on: root)
        addSrwBase(on: root)
        addSrwShadow(on: root)
        polishSoftSnakeRiverWheatCrestMaterials(on: root)
    }

    private static func addSrwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSrwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnakeRiverWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrwStems(on root: SCNNode) {
        if root.childNode(withName: "htSrwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnakeRiverWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSrwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnakeRiverWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSrwBees(on root: SCNNode) {
        if root.childNode(withName: "htSrwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnakeRiverWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrwDew(on root: SCNNode) {
        if root.childNode(withName: "htSrwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnakeRiverWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSrwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSrwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnakeRiverWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSrwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSrwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnakeRiverWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSrwStone(on root: SCNNode) {
        if root.childNode(withName: "htSrwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnakeRiverWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSrwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSrwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnakeRiverWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSrwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnakeRiverWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrwBase(on root: SCNNode) {
        if root.childNode(withName: "htSrwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnakeRiverWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSrwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSrwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSrwShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSnakeRiverWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnakeRiverWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
