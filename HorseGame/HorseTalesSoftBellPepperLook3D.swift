import SceneKit
import UIKit

/// Soft HT SoftBellPepper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBellPepperLook3D {

    static func applyAll(on root: SCNNode) {{
        addBlpBlooms(on: root)
        addBlpStems(on: root)
        addBlpLeaves(on: root)
        addBlpBees(on: root)
        addBlpDew(on: root)
        addBlpGrass(on: root)
        addBlpButterfly(on: root)
        addBlpStone(on: root)
        addBlpSoil(on: root)
        addBlpCloth(on: root)
        addBlpBase(on: root)
        addBlpShadow(on: root)
        polishSoftBellPepperMaterials(on: root)
    }

    private static func addBlpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBellPepperBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlpStems(on root: SCNNode) {
        if root.childNode(withName: "htBlpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBellPepperStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBellPepperLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlpBees(on root: SCNNode) {
        if root.childNode(withName: "htBlpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBellPepperBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlpDew(on root: SCNNode) {
        if root.childNode(withName: "htBlpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBellPepperDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlpGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBellPepperGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBellPepperButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlpStone(on root: SCNNode) {
        if root.childNode(withName: "htBlpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBellPepperStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlpSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellPepperSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlpCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellPepperCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlpBase(on root: SCNNode) {
        if root.childNode(withName: "htBlpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellPepperBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlpShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlpShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBellPepperShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBellPepperMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
