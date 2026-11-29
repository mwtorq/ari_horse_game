import SceneKit
import UIKit

/// Soft HT SoftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMozBlooms(on: root)
        addMozStems(on: root)
        addMozLeaves(on: root)
        addMozBees(on: root)
        addMozDew(on: root)
        addMozGrass(on: root)
        addMozButterfly(on: root)
        addMozStone(on: root)
        addMozSoil(on: root)
        addMozCloth(on: root)
        addMozBase(on: root)
        addMozShadow(on: root)
        polishSoftMossCrestMaterials(on: root)
    }

    private static func addMozBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMozBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMozStems(on root: SCNNode) {
        if root.childNode(withName: "htMozStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMozLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMozLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMozBees(on root: SCNNode) {
        if root.childNode(withName: "htMozBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMozDew(on root: SCNNode) {
        if root.childNode(withName: "htMozDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMozGrass(on root: SCNNode) {
        if root.childNode(withName: "htMozGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMozButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMozButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMozStone(on root: SCNNode) {
        if root.childNode(withName: "htMozStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMozSoil(on root: SCNNode) {
        if root.childNode(withName: "htMozSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMozCloth(on root: SCNNode) {
        if root.childNode(withName: "htMozCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMozBase(on root: SCNNode) {
        if root.childNode(withName: "htMozBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMozShadow(on root: SCNNode) {
        if root.childNode(withName: "htMozShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMozShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
