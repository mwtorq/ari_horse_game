import SceneKit
import UIKit

/// Soft HT SoftStirrupClipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupClipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXIBlooms(on: root)
        addHXIStems(on: root)
        addHXILeaves(on: root)
        addHXIBees(on: root)
        addHXIDew(on: root)
        addHXIGrass(on: root)
        addHXIButterfly(on: root)
        addHXIStone(on: root)
        addHXISoil(on: root)
        addHXICloth(on: root)
        addHXIBase(on: root)
        addHXIShadow(on: root)
        polishSoftStirrupClipMossCrestMaterials(on: root)
    }

    private static func addHXIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupClipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXIStems(on root: SCNNode) {
        if root.childNode(withName: "htHXIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupClipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupClipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXIBees(on root: SCNNode) {
        if root.childNode(withName: "htHXIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupClipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXIDew(on root: SCNNode) {
        if root.childNode(withName: "htHXIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupClipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupClipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupClipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXIStone(on root: SCNNode) {
        if root.childNode(withName: "htHXIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupClipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXISoil(on root: SCNNode) {
        if root.childNode(withName: "htHXISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupClipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXICloth(on root: SCNNode) {
        if root.childNode(withName: "htHXICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupClipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXIBase(on root: SCNNode) {
        if root.childNode(withName: "htHXIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupClipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStirrupClipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupClipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
