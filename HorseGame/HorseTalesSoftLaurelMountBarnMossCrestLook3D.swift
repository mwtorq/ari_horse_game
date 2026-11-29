import SceneKit
import UIKit

/// Soft HT SoftLaurelMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEOBlooms(on: root)
        addJEOStems(on: root)
        addJEOLeaves(on: root)
        addJEOBees(on: root)
        addJEODew(on: root)
        addJEOGrass(on: root)
        addJEOButterfly(on: root)
        addJEOStone(on: root)
        addJEOSoil(on: root)
        addJEOCloth(on: root)
        addJEOBase(on: root)
        addJEOShadow(on: root)
        polishSoftLaurelMountBarnMossCrestMaterials(on: root)
    }

    private static func addJEOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEOStems(on root: SCNNode) {
        if root.childNode(withName: "htJEOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEOBees(on root: SCNNode) {
        if root.childNode(withName: "htJEOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEODew(on root: SCNNode) {
        if root.childNode(withName: "htJEODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEOStone(on root: SCNNode) {
        if root.childNode(withName: "htJEOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEOBase(on root: SCNNode) {
        if root.childNode(withName: "htJEOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
