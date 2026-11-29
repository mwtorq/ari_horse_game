import SceneKit
import UIKit

/// Soft HT SoftRoma accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRomaLook3D {

    static func applyAll(on root: SCNNode) {{
        addRomBlooms(on: root)
        addRomStems(on: root)
        addRomLeaves(on: root)
        addRomBees(on: root)
        addRomDew(on: root)
        addRomGrass(on: root)
        addRomButterfly(on: root)
        addRomStone(on: root)
        addRomSoil(on: root)
        addRomCloth(on: root)
        addRomBase(on: root)
        addRomShadow(on: root)
        polishSoftRomaMaterials(on: root)
    }

    private static func addRomBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRomBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRomaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRomStems(on root: SCNNode) {
        if root.childNode(withName: "htRomStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRomaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRomLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRomLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRomaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRomBees(on root: SCNNode) {
        if root.childNode(withName: "htRomBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRomaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRomDew(on root: SCNNode) {
        if root.childNode(withName: "htRomDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRomaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRomGrass(on root: SCNNode) {
        if root.childNode(withName: "htRomGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRomaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRomButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRomButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRomaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRomStone(on root: SCNNode) {
        if root.childNode(withName: "htRomStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRomaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRomSoil(on root: SCNNode) {
        if root.childNode(withName: "htRomSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRomaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRomCloth(on root: SCNNode) {
        if root.childNode(withName: "htRomCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRomaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRomBase(on root: SCNNode) {
        if root.childNode(withName: "htRomBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRomaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRomShadow(on root: SCNNode) {
        if root.childNode(withName: "htRomShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRomShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRomaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRomaMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
