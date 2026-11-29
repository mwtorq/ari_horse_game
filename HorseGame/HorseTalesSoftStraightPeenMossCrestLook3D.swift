import SceneKit
import UIKit

/// Soft HT SoftStraightPeenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStraightPeenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDARBlooms(on: root)
        addDARStems(on: root)
        addDARLeaves(on: root)
        addDARBees(on: root)
        addDARDew(on: root)
        addDARGrass(on: root)
        addDARButterfly(on: root)
        addDARStone(on: root)
        addDARSoil(on: root)
        addDARCloth(on: root)
        addDARBase(on: root)
        addDARShadow(on: root)
        polishSoftStraightPeenMossCrestMaterials(on: root)
    }

    private static func addDARBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDARBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStraightPeenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDARStems(on root: SCNNode) {
        if root.childNode(withName: "htDARStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStraightPeenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDARLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDARLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStraightPeenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDARBees(on root: SCNNode) {
        if root.childNode(withName: "htDARBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStraightPeenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDARDew(on root: SCNNode) {
        if root.childNode(withName: "htDARDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStraightPeenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDARGrass(on root: SCNNode) {
        if root.childNode(withName: "htDARGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStraightPeenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDARButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDARButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStraightPeenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDARStone(on root: SCNNode) {
        if root.childNode(withName: "htDARStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStraightPeenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDARSoil(on root: SCNNode) {
        if root.childNode(withName: "htDARSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightPeenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDARCloth(on root: SCNNode) {
        if root.childNode(withName: "htDARCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightPeenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDARBase(on root: SCNNode) {
        if root.childNode(withName: "htDARBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightPeenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDARShadow(on root: SCNNode) {
        if root.childNode(withName: "htDARShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDARShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStraightPeenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStraightPeenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
