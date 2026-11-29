import SceneKit
import UIKit

/// Soft HT SoftBullockOrioleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullockOrioleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJIBlooms(on: root)
        addBJIStems(on: root)
        addBJILeaves(on: root)
        addBJIBees(on: root)
        addBJIDew(on: root)
        addBJIGrass(on: root)
        addBJIButterfly(on: root)
        addBJIStone(on: root)
        addBJISoil(on: root)
        addBJICloth(on: root)
        addBJIBase(on: root)
        addBJIShadow(on: root)
        polishSoftBullockOrioleMossCrestMaterials(on: root)
    }

    private static func addBJIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullockOrioleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJIStems(on root: SCNNode) {
        if root.childNode(withName: "htBJIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullockOrioleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullockOrioleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJIBees(on root: SCNNode) {
        if root.childNode(withName: "htBJIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullockOrioleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJIDew(on root: SCNNode) {
        if root.childNode(withName: "htBJIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullockOrioleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullockOrioleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullockOrioleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJIStone(on root: SCNNode) {
        if root.childNode(withName: "htBJIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullockOrioleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJISoil(on root: SCNNode) {
        if root.childNode(withName: "htBJISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullockOrioleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJICloth(on root: SCNNode) {
        if root.childNode(withName: "htBJICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullockOrioleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJIBase(on root: SCNNode) {
        if root.childNode(withName: "htBJIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullockOrioleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBullockOrioleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullockOrioleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
