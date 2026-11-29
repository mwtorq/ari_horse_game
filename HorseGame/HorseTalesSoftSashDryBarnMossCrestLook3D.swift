import SceneKit
import UIKit

/// Soft HT SoftSashDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITIBlooms(on: root)
        addITIStems(on: root)
        addITILeaves(on: root)
        addITIBees(on: root)
        addITIDew(on: root)
        addITIGrass(on: root)
        addITIButterfly(on: root)
        addITIStone(on: root)
        addITISoil(on: root)
        addITICloth(on: root)
        addITIBase(on: root)
        addITIShadow(on: root)
        polishSoftSashDryBarnMossCrestMaterials(on: root)
    }

    private static func addITIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITIStems(on root: SCNNode) {
        if root.childNode(withName: "htITIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITILeaves(on root: SCNNode) {
        if root.childNode(withName: "htITILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITILeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITIBees(on root: SCNNode) {
        if root.childNode(withName: "htITIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITIDew(on root: SCNNode) {
        if root.childNode(withName: "htITIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITIGrass(on root: SCNNode) {
        if root.childNode(withName: "htITIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITIStone(on root: SCNNode) {
        if root.childNode(withName: "htITIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITISoil(on root: SCNNode) {
        if root.childNode(withName: "htITISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITISoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITICloth(on root: SCNNode) {
        if root.childNode(withName: "htITICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITICloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITIBase(on root: SCNNode) {
        if root.childNode(withName: "htITIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITIShadow(on root: SCNNode) {
        if root.childNode(withName: "htITIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITIShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSashDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
