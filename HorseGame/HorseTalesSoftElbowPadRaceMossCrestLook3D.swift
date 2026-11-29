import SceneKit
import UIKit

/// Soft HT SoftElbowPadRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftElbowPadRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNSBlooms(on: root)
        addGNSStems(on: root)
        addGNSLeaves(on: root)
        addGNSBees(on: root)
        addGNSDew(on: root)
        addGNSGrass(on: root)
        addGNSButterfly(on: root)
        addGNSStone(on: root)
        addGNSSoil(on: root)
        addGNSCloth(on: root)
        addGNSBase(on: root)
        addGNSShadow(on: root)
        polishSoftElbowPadRaceMossCrestMaterials(on: root)
    }

    private static func addGNSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softElbowPadRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNSStems(on root: SCNNode) {
        if root.childNode(withName: "htGNSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softElbowPadRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softElbowPadRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNSBees(on root: SCNNode) {
        if root.childNode(withName: "htGNSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softElbowPadRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNSDew(on root: SCNNode) {
        if root.childNode(withName: "htGNSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softElbowPadRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softElbowPadRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softElbowPadRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNSStone(on root: SCNNode) {
        if root.childNode(withName: "htGNSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softElbowPadRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElbowPadRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElbowPadRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNSBase(on root: SCNNode) {
        if root.childNode(withName: "htGNSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElbowPadRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softElbowPadRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftElbowPadRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
