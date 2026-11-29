import SceneKit
import UIKit

/// Soft HT SoftJalapeno accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJalapenoLook3D {

    static func applyAll(on root: SCNNode) {{
        addJalBlooms(on: root)
        addJalStems(on: root)
        addJalLeaves(on: root)
        addJalBees(on: root)
        addJalDew(on: root)
        addJalGrass(on: root)
        addJalButterfly(on: root)
        addJalStone(on: root)
        addJalSoil(on: root)
        addJalCloth(on: root)
        addJalBase(on: root)
        addJalShadow(on: root)
        polishSoftJalapenoMaterials(on: root)
    }

    private static func addJalBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJalBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJalapenoBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJalStems(on root: SCNNode) {
        if root.childNode(withName: "htJalStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJalapenoStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJalLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJalLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJalapenoLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJalBees(on root: SCNNode) {
        if root.childNode(withName: "htJalBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJalapenoBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJalDew(on root: SCNNode) {
        if root.childNode(withName: "htJalDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJalapenoDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJalGrass(on root: SCNNode) {
        if root.childNode(withName: "htJalGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJalapenoGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJalButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJalButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJalapenoButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJalStone(on root: SCNNode) {
        if root.childNode(withName: "htJalStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJalapenoStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJalSoil(on root: SCNNode) {
        if root.childNode(withName: "htJalSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJalCloth(on root: SCNNode) {
        if root.childNode(withName: "htJalCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJalBase(on root: SCNNode) {
        if root.childNode(withName: "htJalBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJalShadow(on root: SCNNode) {
        if root.childNode(withName: "htJalShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJalShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJalapenoShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJalapenoMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
