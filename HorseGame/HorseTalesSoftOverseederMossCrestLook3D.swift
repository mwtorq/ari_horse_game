import SceneKit
import UIKit

/// Soft HT SoftOverseederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOverseederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDPABlooms(on: root)
        addDPAStems(on: root)
        addDPALeaves(on: root)
        addDPABees(on: root)
        addDPADew(on: root)
        addDPAGrass(on: root)
        addDPAButterfly(on: root)
        addDPAStone(on: root)
        addDPASoil(on: root)
        addDPACloth(on: root)
        addDPABase(on: root)
        addDPAShadow(on: root)
        polishSoftOverseederMossCrestMaterials(on: root)
    }

    private static func addDPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softOverseederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPAStems(on root: SCNNode) {
        if root.childNode(withName: "htDPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softOverseederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softOverseederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDPABees(on root: SCNNode) {
        if root.childNode(withName: "htDPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softOverseederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPADew(on root: SCNNode) {
        if root.childNode(withName: "htDPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softOverseederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softOverseederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softOverseederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDPAStone(on root: SCNNode) {
        if root.childNode(withName: "htDPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softOverseederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDPASoil(on root: SCNNode) {
        if root.childNode(withName: "htDPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOverseederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPACloth(on root: SCNNode) {
        if root.childNode(withName: "htDPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOverseederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPABase(on root: SCNNode) {
        if root.childNode(withName: "htDPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOverseederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDPAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softOverseederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOverseederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
