import SceneKit
import UIKit

/// Soft HT SoftTapeFenceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapeFenceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOABlooms(on: root)
        addCOAStems(on: root)
        addCOALeaves(on: root)
        addCOABees(on: root)
        addCOADew(on: root)
        addCOAGrass(on: root)
        addCOAButterfly(on: root)
        addCOAStone(on: root)
        addCOASoil(on: root)
        addCOACloth(on: root)
        addCOABase(on: root)
        addCOAShadow(on: root)
        polishSoftTapeFenceMossCrestMaterials(on: root)
    }

    private static func addCOABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapeFenceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOAStems(on root: SCNNode) {
        if root.childNode(withName: "htCOAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapeFenceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapeFenceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOABees(on root: SCNNode) {
        if root.childNode(withName: "htCOABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapeFenceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOADew(on root: SCNNode) {
        if root.childNode(withName: "htCOADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapeFenceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapeFenceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapeFenceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOAStone(on root: SCNNode) {
        if root.childNode(withName: "htCOAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapeFenceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOASoil(on root: SCNNode) {
        if root.childNode(withName: "htCOASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapeFenceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOACloth(on root: SCNNode) {
        if root.childNode(withName: "htCOACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapeFenceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOABase(on root: SCNNode) {
        if root.childNode(withName: "htCOABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapeFenceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTapeFenceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapeFenceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
