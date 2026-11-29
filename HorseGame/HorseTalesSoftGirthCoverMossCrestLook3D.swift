import SceneKit
import UIKit

/// Soft HT SoftGirthCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWABlooms(on: root)
        addAWAStems(on: root)
        addAWALeaves(on: root)
        addAWABees(on: root)
        addAWADew(on: root)
        addAWAGrass(on: root)
        addAWAButterfly(on: root)
        addAWAStone(on: root)
        addAWASoil(on: root)
        addAWACloth(on: root)
        addAWABase(on: root)
        addAWAShadow(on: root)
        polishSoftGirthCoverMossCrestMaterials(on: root)
    }

    private static func addAWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWAStems(on root: SCNNode) {
        if root.childNode(withName: "htAWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWABees(on root: SCNNode) {
        if root.childNode(withName: "htAWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWADew(on root: SCNNode) {
        if root.childNode(withName: "htAWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWAStone(on root: SCNNode) {
        if root.childNode(withName: "htAWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWASoil(on root: SCNNode) {
        if root.childNode(withName: "htAWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWACloth(on root: SCNNode) {
        if root.childNode(withName: "htAWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWABase(on root: SCNNode) {
        if root.childNode(withName: "htAWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGirthCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
