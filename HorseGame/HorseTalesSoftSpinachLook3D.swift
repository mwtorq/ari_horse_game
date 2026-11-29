import SceneKit
import UIKit

/// Soft HT SoftSpinach accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpinachLook3D {

    static func applyAll(on root: SCNNode) {
        addSncBlooms(on: root)
        addSncStems(on: root)
        addSncLeaves(on: root)
        addSncBees(on: root)
        addSncDew(on: root)
        addSncGrass(on: root)
        addSncButterfly(on: root)
        addSncStone(on: root)
        addSncSoil(on: root)
        addSncCloth(on: root)
        addSncBase(on: root)
        addSncShadow(on: root)
        polishSoftSpinachMaterials(on: root)
    }

    private static func addSncBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSncBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpinachBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSncStems(on root: SCNNode) {
        if root.childNode(withName: "htSncStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpinachStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSncLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSncLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpinachLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSncBees(on root: SCNNode) {
        if root.childNode(withName: "htSncBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpinachBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSncDew(on root: SCNNode) {
        if root.childNode(withName: "htSncDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpinachDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSncGrass(on root: SCNNode) {
        if root.childNode(withName: "htSncGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpinachGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSncButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSncButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpinachButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSncStone(on root: SCNNode) {
        if root.childNode(withName: "htSncStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpinachStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSncSoil(on root: SCNNode) {
        if root.childNode(withName: "htSncSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpinachSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSncCloth(on root: SCNNode) {
        if root.childNode(withName: "htSncCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpinachCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSncBase(on root: SCNNode) {
        if root.childNode(withName: "htSncBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpinachBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSncShadow(on root: SCNNode) {
        if root.childNode(withName: "htSncShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSncShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpinachShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpinachMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
