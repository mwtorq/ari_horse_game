import SceneKit
import UIKit

/// Soft HT SoftWhipLungeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipLungeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLIBlooms(on: root)
        addFLIStems(on: root)
        addFLILeaves(on: root)
        addFLIBees(on: root)
        addFLIDew(on: root)
        addFLIGrass(on: root)
        addFLIButterfly(on: root)
        addFLIStone(on: root)
        addFLISoil(on: root)
        addFLICloth(on: root)
        addFLIBase(on: root)
        addFLIShadow(on: root)
        polishSoftWhipLungeBarnMossCrestMaterials(on: root)
    }

    private static func addFLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipLungeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLIStems(on root: SCNNode) {
        if root.childNode(withName: "htFLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipLungeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipLungeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLIBees(on root: SCNNode) {
        if root.childNode(withName: "htFLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipLungeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLIDew(on root: SCNNode) {
        if root.childNode(withName: "htFLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipLungeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipLungeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipLungeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLIStone(on root: SCNNode) {
        if root.childNode(withName: "htFLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipLungeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLISoil(on root: SCNNode) {
        if root.childNode(withName: "htFLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhipLungeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLICloth(on root: SCNNode) {
        if root.childNode(withName: "htFLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhipLungeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLIBase(on root: SCNNode) {
        if root.childNode(withName: "htFLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhipLungeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWhipLungeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipLungeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
