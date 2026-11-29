import SceneKit
import UIKit

/// Soft HT SoftSneezeweedMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSneezeweedMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTiwBlooms(on: root)
        addTiwStems(on: root)
        addTiwLeaves(on: root)
        addTiwBees(on: root)
        addTiwDew(on: root)
        addTiwGrass(on: root)
        addTiwButterfly(on: root)
        addTiwStone(on: root)
        addTiwSoil(on: root)
        addTiwCloth(on: root)
        addTiwBase(on: root)
        addTiwShadow(on: root)
        polishSoftSneezeweedMossCrestMaterials(on: root)
    }

    private static func addTiwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTiwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSneezeweedMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiwStems(on root: SCNNode) {
        if root.childNode(withName: "htTiwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSneezeweedMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTiwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSneezeweedMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTiwBees(on root: SCNNode) {
        if root.childNode(withName: "htTiwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSneezeweedMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiwDew(on root: SCNNode) {
        if root.childNode(withName: "htTiwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSneezeweedMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTiwGrass(on root: SCNNode) {
        if root.childNode(withName: "htTiwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSneezeweedMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTiwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTiwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSneezeweedMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTiwStone(on root: SCNNode) {
        if root.childNode(withName: "htTiwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSneezeweedMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTiwSoil(on root: SCNNode) {
        if root.childNode(withName: "htTiwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiwCloth(on root: SCNNode) {
        if root.childNode(withName: "htTiwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiwBase(on root: SCNNode) {
        if root.childNode(withName: "htTiwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTiwShadow(on root: SCNNode) {
        if root.childNode(withName: "htTiwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTiwShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSneezeweedMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSneezeweedMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
