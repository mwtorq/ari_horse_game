import SceneKit
import UIKit

/// Soft HT SoftNettle accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNettleLook3D {

    static func applyAll(on root: SCNNode) {
        addNtlBlooms(on: root)
        addNtlStems(on: root)
        addNtlLeaves(on: root)
        addNtlBees(on: root)
        addNtlDew(on: root)
        addNtlGrass(on: root)
        addNtlButterfly(on: root)
        addNtlStone(on: root)
        addNtlSoil(on: root)
        addNtlCloth(on: root)
        addNtlBase(on: root)
        addNtlShadow(on: root)
        polishSoftNettleMaterials(on: root)
    }

    private static func addNtlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNtlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNettleBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtlStems(on root: SCNNode) {
        if root.childNode(withName: "htNtlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNettleStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNtlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNettleLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNtlBees(on root: SCNNode) {
        if root.childNode(withName: "htNtlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNettleBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtlDew(on root: SCNNode) {
        if root.childNode(withName: "htNtlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNettleDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNtlGrass(on root: SCNNode) {
        if root.childNode(withName: "htNtlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNettleGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNtlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNtlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNettleButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNtlStone(on root: SCNNode) {
        if root.childNode(withName: "htNtlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNettleStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNtlSoil(on root: SCNNode) {
        if root.childNode(withName: "htNtlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtlCloth(on root: SCNNode) {
        if root.childNode(withName: "htNtlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtlBase(on root: SCNNode) {
        if root.childNode(withName: "htNtlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNtlShadow(on root: SCNNode) {
        if root.childNode(withName: "htNtlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNtlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNettleShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNettleMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
