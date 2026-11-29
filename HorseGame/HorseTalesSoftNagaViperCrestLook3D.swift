import SceneKit
import UIKit

/// Soft HT SoftNagaViperCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNagaViperCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmmBlooms(on: root)
        addCmmStems(on: root)
        addCmmLeaves(on: root)
        addCmmBees(on: root)
        addCmmDew(on: root)
        addCmmGrass(on: root)
        addCmmButterfly(on: root)
        addCmmStone(on: root)
        addCmmSoil(on: root)
        addCmmCloth(on: root)
        addCmmBase(on: root)
        addCmmShadow(on: root)
        polishSoftNagaViperCrestMaterials(on: root)
    }

    private static func addCmmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNagaViperCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmmStems(on root: SCNNode) {
        if root.childNode(withName: "htCmmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNagaViperCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNagaViperCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmmBees(on root: SCNNode) {
        if root.childNode(withName: "htCmmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNagaViperCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmmDew(on root: SCNNode) {
        if root.childNode(withName: "htCmmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNagaViperCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmmGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNagaViperCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNagaViperCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmmStone(on root: SCNNode) {
        if root.childNode(withName: "htCmmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNagaViperCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmmSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNagaViperCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmmCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNagaViperCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmmBase(on root: SCNNode) {
        if root.childNode(withName: "htCmmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNagaViperCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmmShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmmShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNagaViperCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNagaViperCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
