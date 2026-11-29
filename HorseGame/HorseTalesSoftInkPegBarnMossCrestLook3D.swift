import SceneKit
import UIKit

/// Soft HT SoftInkPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLOBlooms(on: root)
        addJLOStems(on: root)
        addJLOLeaves(on: root)
        addJLOBees(on: root)
        addJLODew(on: root)
        addJLOGrass(on: root)
        addJLOButterfly(on: root)
        addJLOStone(on: root)
        addJLOSoil(on: root)
        addJLOCloth(on: root)
        addJLOBase(on: root)
        addJLOShadow(on: root)
        polishSoftInkPegBarnMossCrestMaterials(on: root)
    }

    private static func addJLOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLOStems(on root: SCNNode) {
        if root.childNode(withName: "htJLOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLOBees(on root: SCNNode) {
        if root.childNode(withName: "htJLOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLODew(on root: SCNNode) {
        if root.childNode(withName: "htJLODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLOStone(on root: SCNNode) {
        if root.childNode(withName: "htJLOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLOBase(on root: SCNNode) {
        if root.childNode(withName: "htJLOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softInkPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
