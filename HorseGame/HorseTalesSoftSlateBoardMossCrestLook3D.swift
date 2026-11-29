import SceneKit
import UIKit

/// Soft HT SoftSlateBoardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlateBoardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVskBlooms(on: root)
        addVskStems(on: root)
        addVskLeaves(on: root)
        addVskBees(on: root)
        addVskDew(on: root)
        addVskGrass(on: root)
        addVskButterfly(on: root)
        addVskStone(on: root)
        addVskSoil(on: root)
        addVskCloth(on: root)
        addVskBase(on: root)
        addVskShadow(on: root)
        polishSoftSlateBoardMossCrestMaterials(on: root)
    }

    private static func addVskBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVskBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlateBoardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVskStems(on root: SCNNode) {
        if root.childNode(withName: "htVskStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlateBoardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVskLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVskLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlateBoardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVskBees(on root: SCNNode) {
        if root.childNode(withName: "htVskBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlateBoardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVskDew(on root: SCNNode) {
        if root.childNode(withName: "htVskDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlateBoardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVskGrass(on root: SCNNode) {
        if root.childNode(withName: "htVskGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlateBoardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVskButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVskButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlateBoardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVskStone(on root: SCNNode) {
        if root.childNode(withName: "htVskStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlateBoardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVskSoil(on root: SCNNode) {
        if root.childNode(withName: "htVskSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlateBoardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVskCloth(on root: SCNNode) {
        if root.childNode(withName: "htVskCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlateBoardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVskBase(on root: SCNNode) {
        if root.childNode(withName: "htVskBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlateBoardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVskShadow(on root: SCNNode) {
        if root.childNode(withName: "htVskShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVskShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSlateBoardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlateBoardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
