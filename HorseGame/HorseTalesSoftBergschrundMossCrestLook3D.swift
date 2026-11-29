import SceneKit
import UIKit

/// Soft HT SoftBergschrundMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBergschrundMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMsxBlooms(on: root)
        addMsxStems(on: root)
        addMsxLeaves(on: root)
        addMsxBees(on: root)
        addMsxDew(on: root)
        addMsxGrass(on: root)
        addMsxButterfly(on: root)
        addMsxStone(on: root)
        addMsxSoil(on: root)
        addMsxCloth(on: root)
        addMsxBase(on: root)
        addMsxShadow(on: root)
        polishSoftBergschrundMossCrestMaterials(on: root)
    }

    private static func addMsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBergschrundMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsxStems(on root: SCNNode) {
        if root.childNode(withName: "htMsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBergschrundMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBergschrundMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsxBees(on root: SCNNode) {
        if root.childNode(withName: "htMsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBergschrundMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsxDew(on root: SCNNode) {
        if root.childNode(withName: "htMsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBergschrundMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBergschrundMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBergschrundMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsxStone(on root: SCNNode) {
        if root.childNode(withName: "htMsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBergschrundMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBergschrundMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBergschrundMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsxBase(on root: SCNNode) {
        if root.childNode(withName: "htMsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBergschrundMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBergschrundMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBergschrundMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
