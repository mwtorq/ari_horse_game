import SceneKit
import UIKit

/// Soft HT SoftPersimmonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPersimmonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKFBlooms(on: root)
        addAKFStems(on: root)
        addAKFLeaves(on: root)
        addAKFBees(on: root)
        addAKFDew(on: root)
        addAKFGrass(on: root)
        addAKFButterfly(on: root)
        addAKFStone(on: root)
        addAKFSoil(on: root)
        addAKFCloth(on: root)
        addAKFBase(on: root)
        addAKFShadow(on: root)
        polishSoftPersimmonRowMossCrestMaterials(on: root)
    }

    private static func addAKFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPersimmonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKFStems(on root: SCNNode) {
        if root.childNode(withName: "htAKFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPersimmonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPersimmonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKFBees(on root: SCNNode) {
        if root.childNode(withName: "htAKFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPersimmonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKFDew(on root: SCNNode) {
        if root.childNode(withName: "htAKFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPersimmonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPersimmonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPersimmonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKFStone(on root: SCNNode) {
        if root.childNode(withName: "htAKFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPersimmonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPersimmonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPersimmonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKFBase(on root: SCNNode) {
        if root.childNode(withName: "htAKFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPersimmonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPersimmonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPersimmonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
