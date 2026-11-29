import SceneKit
import UIKit

/// Soft HT SoftBokChoy accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBokChoyLook3D {

    static func applyAll(on root: SCNNode) {{
        addBokBlooms(on: root)
        addBokStems(on: root)
        addBokLeaves(on: root)
        addBokBees(on: root)
        addBokDew(on: root)
        addBokGrass(on: root)
        addBokButterfly(on: root)
        addBokStone(on: root)
        addBokSoil(on: root)
        addBokCloth(on: root)
        addBokBase(on: root)
        addBokShadow(on: root)
        polishSoftBokChoyMaterials(on: root)
    }

    private static func addBokBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBokBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBokChoyBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBokStems(on root: SCNNode) {
        if root.childNode(withName: "htBokStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBokChoyStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBokLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBokLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBokChoyLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBokBees(on root: SCNNode) {
        if root.childNode(withName: "htBokBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBokChoyBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBokDew(on root: SCNNode) {
        if root.childNode(withName: "htBokDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBokChoyDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBokGrass(on root: SCNNode) {
        if root.childNode(withName: "htBokGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBokChoyGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBokButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBokButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBokChoyButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBokStone(on root: SCNNode) {
        if root.childNode(withName: "htBokStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBokChoyStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBokSoil(on root: SCNNode) {
        if root.childNode(withName: "htBokSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBokChoySoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBokCloth(on root: SCNNode) {
        if root.childNode(withName: "htBokCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBokChoyCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBokBase(on root: SCNNode) {
        if root.childNode(withName: "htBokBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBokChoyBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBokShadow(on root: SCNNode) {
        if root.childNode(withName: "htBokShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBokShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBokChoyShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBokChoyMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
