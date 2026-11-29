import SceneKit
import UIKit

/// Soft HT SoftBadgeTapeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeTapeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addESABlooms(on: root)
        addESAStems(on: root)
        addESALeaves(on: root)
        addESABees(on: root)
        addESADew(on: root)
        addESAGrass(on: root)
        addESAButterfly(on: root)
        addESAStone(on: root)
        addESASoil(on: root)
        addESACloth(on: root)
        addESABase(on: root)
        addESAShadow(on: root)
        polishSoftBadgeTapeMossCrestMaterials(on: root)
    }

    private static func addESABlooms(on root: SCNNode) {
        if root.childNode(withName: "htESABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeTapeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESAStems(on root: SCNNode) {
        if root.childNode(withName: "htESAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeTapeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESALeaves(on root: SCNNode) {
        if root.childNode(withName: "htESALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeTapeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addESABees(on root: SCNNode) {
        if root.childNode(withName: "htESABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeTapeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESADew(on root: SCNNode) {
        if root.childNode(withName: "htESADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeTapeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addESAGrass(on root: SCNNode) {
        if root.childNode(withName: "htESAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeTapeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addESAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htESAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeTapeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addESAStone(on root: SCNNode) {
        if root.childNode(withName: "htESAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeTapeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addESASoil(on root: SCNNode) {
        if root.childNode(withName: "htESASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeTapeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESACloth(on root: SCNNode) {
        if root.childNode(withName: "htESACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeTapeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESABase(on root: SCNNode) {
        if root.childNode(withName: "htESABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeTapeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addESAShadow(on root: SCNNode) {
        if root.childNode(withName: "htESAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htESAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadgeTapeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeTapeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
