import SceneKit
import UIKit

/// Soft HT SoftDriftPunchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDriftPunchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDABlooms(on: root)
        addCDAStems(on: root)
        addCDALeaves(on: root)
        addCDABees(on: root)
        addCDADew(on: root)
        addCDAGrass(on: root)
        addCDAButterfly(on: root)
        addCDAStone(on: root)
        addCDASoil(on: root)
        addCDACloth(on: root)
        addCDABase(on: root)
        addCDAShadow(on: root)
        polishSoftDriftPunchMossCrestMaterials(on: root)
    }

    private static func addCDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDABlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDriftPunchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDAStems(on root: SCNNode) {
        if root.childNode(withName: "htCDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDAStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDriftPunchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDALeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDriftPunchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDABees(on root: SCNNode) {
        if root.childNode(withName: "htCDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDABees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDriftPunchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDADew(on root: SCNNode) {
        if root.childNode(withName: "htCDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDADew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDriftPunchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDAGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDriftPunchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDAButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDriftPunchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDAStone(on root: SCNNode) {
        if root.childNode(withName: "htCDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDAStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDriftPunchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDASoil(on root: SCNNode) {
        if root.childNode(withName: "htCDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDASoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDriftPunchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDACloth(on root: SCNNode) {
        if root.childNode(withName: "htCDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDACloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDriftPunchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDABase(on root: SCNNode) {
        if root.childNode(withName: "htCDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDABase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDriftPunchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDAShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDriftPunchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDriftPunchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
