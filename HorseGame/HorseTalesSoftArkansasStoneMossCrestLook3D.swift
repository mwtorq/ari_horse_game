import SceneKit
import UIKit

/// Soft HT SoftArkansasStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArkansasStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUFBlooms(on: root)
        addCUFStems(on: root)
        addCUFLeaves(on: root)
        addCUFBees(on: root)
        addCUFDew(on: root)
        addCUFGrass(on: root)
        addCUFButterfly(on: root)
        addCUFStone(on: root)
        addCUFSoil(on: root)
        addCUFCloth(on: root)
        addCUFBase(on: root)
        addCUFShadow(on: root)
        polishSoftArkansasStoneMossCrestMaterials(on: root)
    }

    private static func addCUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArkansasStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUFStems(on root: SCNNode) {
        if root.childNode(withName: "htCUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArkansasStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArkansasStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUFBees(on root: SCNNode) {
        if root.childNode(withName: "htCUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArkansasStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUFDew(on root: SCNNode) {
        if root.childNode(withName: "htCUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArkansasStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArkansasStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArkansasStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUFStone(on root: SCNNode) {
        if root.childNode(withName: "htCUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArkansasStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArkansasStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArkansasStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUFBase(on root: SCNNode) {
        if root.childNode(withName: "htCUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArkansasStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUFShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArkansasStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArkansasStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
