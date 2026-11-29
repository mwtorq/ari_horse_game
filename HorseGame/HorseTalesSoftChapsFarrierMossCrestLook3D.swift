import SceneKit
import UIKit

/// Soft HT SoftChapsFarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsFarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZIBlooms(on: root)
        addEZIStems(on: root)
        addEZILeaves(on: root)
        addEZIBees(on: root)
        addEZIDew(on: root)
        addEZIGrass(on: root)
        addEZIButterfly(on: root)
        addEZIStone(on: root)
        addEZISoil(on: root)
        addEZICloth(on: root)
        addEZIBase(on: root)
        addEZIShadow(on: root)
        polishSoftChapsFarrierMossCrestMaterials(on: root)
    }

    private static func addEZIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsFarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZIStems(on root: SCNNode) {
        if root.childNode(withName: "htEZIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsFarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsFarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZIBees(on root: SCNNode) {
        if root.childNode(withName: "htEZIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsFarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZIDew(on root: SCNNode) {
        if root.childNode(withName: "htEZIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsFarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsFarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsFarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZIStone(on root: SCNNode) {
        if root.childNode(withName: "htEZIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsFarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZISoil(on root: SCNNode) {
        if root.childNode(withName: "htEZISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsFarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZICloth(on root: SCNNode) {
        if root.childNode(withName: "htEZICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsFarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZIBase(on root: SCNNode) {
        if root.childNode(withName: "htEZIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsFarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsFarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsFarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
