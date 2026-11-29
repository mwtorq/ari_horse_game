import SceneKit
import UIKit

/// Soft HT SoftTeffRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTeffRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEFBlooms(on: root)
        addAEFStems(on: root)
        addAEFLeaves(on: root)
        addAEFBees(on: root)
        addAEFDew(on: root)
        addAEFGrass(on: root)
        addAEFButterfly(on: root)
        addAEFStone(on: root)
        addAEFSoil(on: root)
        addAEFCloth(on: root)
        addAEFBase(on: root)
        addAEFShadow(on: root)
        polishSoftTeffRowMossCrestMaterials(on: root)
    }

    private static func addAEFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTeffRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEFStems(on root: SCNNode) {
        if root.childNode(withName: "htAEFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTeffRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTeffRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEFBees(on root: SCNNode) {
        if root.childNode(withName: "htAEFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTeffRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEFDew(on root: SCNNode) {
        if root.childNode(withName: "htAEFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTeffRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTeffRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTeffRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEFStone(on root: SCNNode) {
        if root.childNode(withName: "htAEFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTeffRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeffRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeffRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEFBase(on root: SCNNode) {
        if root.childNode(withName: "htAEFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeffRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTeffRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTeffRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
