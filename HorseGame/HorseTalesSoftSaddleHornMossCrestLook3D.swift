import SceneKit
import UIKit

/// Soft HT SoftSaddleHornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleHornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYFBlooms(on: root)
        addAYFStems(on: root)
        addAYFLeaves(on: root)
        addAYFBees(on: root)
        addAYFDew(on: root)
        addAYFGrass(on: root)
        addAYFButterfly(on: root)
        addAYFStone(on: root)
        addAYFSoil(on: root)
        addAYFCloth(on: root)
        addAYFBase(on: root)
        addAYFShadow(on: root)
        polishSoftSaddleHornMossCrestMaterials(on: root)
    }

    private static func addAYFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleHornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYFStems(on root: SCNNode) {
        if root.childNode(withName: "htAYFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleHornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleHornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYFBees(on root: SCNNode) {
        if root.childNode(withName: "htAYFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleHornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYFDew(on root: SCNNode) {
        if root.childNode(withName: "htAYFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleHornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleHornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleHornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYFStone(on root: SCNNode) {
        if root.childNode(withName: "htAYFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleHornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleHornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleHornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYFBase(on root: SCNNode) {
        if root.childNode(withName: "htAYFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleHornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleHornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleHornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
