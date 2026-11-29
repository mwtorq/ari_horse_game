import SceneKit
import UIKit

/// Soft HT SoftPoloWrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoloWrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUFBlooms(on: root)
        addAUFStems(on: root)
        addAUFLeaves(on: root)
        addAUFBees(on: root)
        addAUFDew(on: root)
        addAUFGrass(on: root)
        addAUFButterfly(on: root)
        addAUFStone(on: root)
        addAUFSoil(on: root)
        addAUFCloth(on: root)
        addAUFBase(on: root)
        addAUFShadow(on: root)
        polishSoftPoloWrapMossCrestMaterials(on: root)
    }

    private static func addAUFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoloWrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUFStems(on root: SCNNode) {
        if root.childNode(withName: "htAUFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoloWrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoloWrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUFBees(on root: SCNNode) {
        if root.childNode(withName: "htAUFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoloWrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUFDew(on root: SCNNode) {
        if root.childNode(withName: "htAUFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoloWrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUFGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoloWrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoloWrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUFStone(on root: SCNNode) {
        if root.childNode(withName: "htAUFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoloWrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUFSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoloWrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUFCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoloWrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUFBase(on root: SCNNode) {
        if root.childNode(withName: "htAUFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoloWrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUFShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPoloWrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoloWrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
