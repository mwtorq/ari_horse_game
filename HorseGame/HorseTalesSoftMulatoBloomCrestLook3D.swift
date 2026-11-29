import SceneKit
import UIKit

/// Soft HT SoftMulatoBloomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMulatoBloomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTssBlooms(on: root)
        addTssStems(on: root)
        addTssLeaves(on: root)
        addTssBees(on: root)
        addTssDew(on: root)
        addTssGrass(on: root)
        addTssButterfly(on: root)
        addTssStone(on: root)
        addTssSoil(on: root)
        addTssCloth(on: root)
        addTssBase(on: root)
        addTssShadow(on: root)
        polishSoftMulatoBloomCrestMaterials(on: root)
    }

    private static func addTssBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTssBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMulatoBloomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTssStems(on root: SCNNode) {
        if root.childNode(withName: "htTssStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMulatoBloomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTssLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTssLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMulatoBloomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTssBees(on root: SCNNode) {
        if root.childNode(withName: "htTssBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMulatoBloomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTssDew(on root: SCNNode) {
        if root.childNode(withName: "htTssDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMulatoBloomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTssGrass(on root: SCNNode) {
        if root.childNode(withName: "htTssGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMulatoBloomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTssButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTssButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMulatoBloomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTssStone(on root: SCNNode) {
        if root.childNode(withName: "htTssStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMulatoBloomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTssSoil(on root: SCNNode) {
        if root.childNode(withName: "htTssSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMulatoBloomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTssCloth(on root: SCNNode) {
        if root.childNode(withName: "htTssCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMulatoBloomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTssBase(on root: SCNNode) {
        if root.childNode(withName: "htTssBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMulatoBloomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTssShadow(on root: SCNNode) {
        if root.childNode(withName: "htTssShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTssShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMulatoBloomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMulatoBloomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
