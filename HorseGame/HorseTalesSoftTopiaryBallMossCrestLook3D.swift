import SceneKit
import UIKit

/// Soft HT SoftTopiaryBallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTopiaryBallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJsxBlooms(on: root)
        addJsxStems(on: root)
        addJsxLeaves(on: root)
        addJsxBees(on: root)
        addJsxDew(on: root)
        addJsxGrass(on: root)
        addJsxButterfly(on: root)
        addJsxStone(on: root)
        addJsxSoil(on: root)
        addJsxCloth(on: root)
        addJsxBase(on: root)
        addJsxShadow(on: root)
        polishSoftTopiaryBallMossCrestMaterials(on: root)
    }

    private static func addJsxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJsxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTopiaryBallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsxStems(on root: SCNNode) {
        if root.childNode(withName: "htJsxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTopiaryBallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJsxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJsxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTopiaryBallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJsxBees(on root: SCNNode) {
        if root.childNode(withName: "htJsxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTopiaryBallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsxDew(on root: SCNNode) {
        if root.childNode(withName: "htJsxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTopiaryBallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJsxGrass(on root: SCNNode) {
        if root.childNode(withName: "htJsxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTopiaryBallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJsxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJsxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTopiaryBallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJsxStone(on root: SCNNode) {
        if root.childNode(withName: "htJsxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTopiaryBallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJsxSoil(on root: SCNNode) {
        if root.childNode(withName: "htJsxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTopiaryBallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsxCloth(on root: SCNNode) {
        if root.childNode(withName: "htJsxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTopiaryBallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsxBase(on root: SCNNode) {
        if root.childNode(withName: "htJsxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTopiaryBallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJsxShadow(on root: SCNNode) {
        if root.childNode(withName: "htJsxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJsxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTopiaryBallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTopiaryBallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
