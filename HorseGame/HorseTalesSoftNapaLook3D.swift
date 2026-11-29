import SceneKit
import UIKit

/// Soft HT SoftNapa accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNapaLook3D {

    static func applyAll(on root: SCNNode) {{
        addSnpBlooms(on: root)
        addSnpStems(on: root)
        addSnpLeaves(on: root)
        addSnpBees(on: root)
        addSnpDew(on: root)
        addSnpGrass(on: root)
        addSnpButterfly(on: root)
        addSnpStone(on: root)
        addSnpSoil(on: root)
        addSnpCloth(on: root)
        addSnpBase(on: root)
        addSnpShadow(on: root)
        polishSoftNapaMaterials(on: root)
    }

    private static func addSnpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNapaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnpStems(on root: SCNNode) {
        if root.childNode(withName: "htSnpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNapaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNapaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnpBees(on root: SCNNode) {
        if root.childNode(withName: "htSnpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNapaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnpDew(on root: SCNNode) {
        if root.childNode(withName: "htSnpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNapaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnpGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNapaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNapaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnpStone(on root: SCNNode) {
        if root.childNode(withName: "htSnpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNapaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSnpSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnpCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnpBase(on root: SCNNode) {
        if root.childNode(withName: "htSnpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSnpShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNapaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNapaMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
